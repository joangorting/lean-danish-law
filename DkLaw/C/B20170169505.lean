import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20220022129

namespace DkLaw.C.B20170169505
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20160117829", "2", 3⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 8⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20170169505
