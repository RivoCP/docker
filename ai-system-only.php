<?php
// Runs the RivoCP autoinstaller (https://github.com/RivoCP/autoinstaller) unchanged
// up to the command that downloads and installs RivoCP, and stops there. Result: the
// system exactly as the autoinstaller prepares it, without RivoCP. Used for a slave server,
// which is then installed with install.php in expert mode.
// Usage: php ai-system-only.php <unpacked autoinstaller dir> <autoinstaller options...>
// Prints "AI-SYSTEM-ONLY: done" on success. Depends on internals of the autoinstaller
// (RivoCP::init(), RivoCPBaseOS::getOSVersion(), runPerfectSetup(), exec()).

if($argc < 2 || !is_file($argv[1].'/rivocp.ai.php')) {
	fwrite(STDERR, "usage: php ai-system-only.php <autoinstaller dir> <options>\n");
	exit(2);
}
// the constants of rivocp.ai.php
define('APP_DIR', realpath($argv[1]));
define('LIB_DIR', APP_DIR.'/lib');
define('LOG_DIR', '/root/rivocp-install-log');
define('TMP_DIR', APP_DIR.'/var/tmp');
define('CACHE_DIR', APP_DIR.'/var/cache');
require_once LIB_DIR.'/class.RivoCP.inc.php';

class AIStopAtRivoCP extends Exception {
}

// the options as the autoinstaller reads them (RivoCP::init() parses $_SERVER['argv'])
$_SERVER['argv'] = array_merge(array('rivocp.ai.php'), array_slice($argv, 2));
$_SERVER['argc'] = count($_SERVER['argv']);
$init = new ReflectionMethod('RivoCP', 'init');
if(PHP_VERSION_ID < 80100) $init->setAccessible(true);
$init->invoke(null);
if(!empty($_GET['debug'])) RivoCPLog::setLogPriority(RivoCPLog::PRIO_DEBUG);

try {
	$os = RivoCPBaseOS::getOSVersion();
	// the OS class that RivoCPBaseOS::getOSInstance() would choose
	$class = 'RivoCP'.ucfirst($os['ID']).str_replace('.', '', $os['VERSION']).'OS';
	if(!is_file(LIB_DIR.'/os/class.'.$class.'.inc.php')) $class = 'RivoCP'.ucfirst($os['ID']).'OS';
	if(!class_exists($class)) throw new Exception('no OS class '.$class);
	// the same class; every command runs as before except the installation of RivoCP
	eval('class AISystemOnlyOS extends '.$class.' {
		public function exec($cmd, $returncodes_ok = array(), $tries = 1, $retry_codes = null) {
			if(strpos($cmd, "ispconfig3_install") !== false) throw new AIStopAtRivoCP($cmd);
			return parent::exec($cmd, $returncodes_ok, $tries, $retry_codes);
		}
	}');
	RivoCPLog::info('Starting perfect server setup for '.$os['NAME'].' (system only, without RivoCP)', true);
	$installer = new AISystemOnlyOS();
	$installer->runPerfectSetup();
	RivoCPLog::error('Exception occurred: the autoinstaller finished without reaching the RivoCP installation', true);
	exit(1);
} catch(AIStopAtRivoCP $e) {
	// the generated answer file contains passwords and is not needed
	if(is_file('/tmp/ispconfig.autoinstall.ini')) unlink('/tmp/ispconfig.autoinstall.ini');
	RivoCPLog::info('AI-SYSTEM-ONLY: done', true);
	exit(0);
} catch(Exception $e) {
	RivoCPLog::error('Exception occurred: '.get_class($e).' -> '.$e->getMessage(), true);
	exit(1);
}
