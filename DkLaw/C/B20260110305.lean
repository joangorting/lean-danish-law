import DkLaw.Basic
import DkLaw.D.A20130137429
import DkLaw.D.A20150052430
import DkLaw.D.A20160165830
import DkLaw.D.A20160171530
import DkLaw.D.A20240115029
import DkLaw.D.A20250044829
import DkLaw.D.A20250068129
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260110305
open DkLaw

def extRefs_A20130137429_0 : List ExtParaRef := [⟨"§ 4", "A20130137429", "2", 2⟩]
def expectedExtFaults_A20130137429_0 : List ParaFault := []
theorem ext_verified_A20130137429_0 : checkExtParaRefsTo DkLaw.D.A20130137429.law extRefs_A20130137429_0 = expectedExtFaults_A20130137429_0 := by decide +kernel

def extRefs_A20150052430_0 : List ExtParaRef := [⟨"§ 5", "A20150052430", "25", 2⟩]
def expectedExtFaults_A20150052430_0 : List ParaFault := []
theorem ext_verified_A20150052430_0 : checkExtParaRefsTo DkLaw.D.A20150052430.law extRefs_A20150052430_0 = expectedExtFaults_A20150052430_0 := by decide +kernel

def extRefs_A20160165830_0 : List ExtParaRef := [⟨"§ 11", "A20160165830", "2", 1⟩, ⟨"§ 13", "A20160165830", "2", 2⟩]
def expectedExtFaults_A20160165830_0 : List ParaFault := []
theorem ext_verified_A20160165830_0 : checkExtParaRefsTo DkLaw.D.A20160165830.law extRefs_A20160165830_0 = expectedExtFaults_A20160165830_0 := by decide +kernel

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 8", "A20160171530", "3", 2⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 7", "A20240115029", "21", 2⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250044829_0 : List ExtParaRef := [⟨"§ 6", "A20250044829", "9", 2⟩]
def expectedExtFaults_A20250044829_0 : List ParaFault := []
theorem ext_verified_A20250044829_0 : checkExtParaRefsTo DkLaw.D.A20250044829.law extRefs_A20250044829_0 = expectedExtFaults_A20250044829_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 9", "A20250068129", "68", 2⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 10", "A20260089629", "233 b", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 10", "A20260089629 § 233 b", "missing_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260110305
