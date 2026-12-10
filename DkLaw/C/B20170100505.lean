import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.B20170013105

namespace DkLaw.C.B20170100505
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160171530", "1", 0⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_B20170013105_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20170013105", "7", 0⟩, ⟨"§ 6, stk. 2", "B20170013105", "9", 2⟩]
def expectedExtFaults_B20170013105_0 : List ParaFault := []
theorem ext_verified_B20170013105_0 : checkExtParaRefsTo DkLaw.D.B20170013105.law extRefs_B20170013105_0 = expectedExtFaults_B20170013105_0 := by decide +kernel

end DkLaw.C.B20170100505
