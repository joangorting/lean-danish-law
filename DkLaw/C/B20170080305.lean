import DkLaw.Basic
import DkLaw.D.A20170005329
import DkLaw.D.B20170013105

namespace DkLaw.C.B20170080305
open DkLaw

def extRefs_A20170005329_0 : List ExtParaRef := [⟨"§ 2", "A20170005329", "2", 0⟩, ⟨"§ 2", "A20170005329", "3", 0⟩, ⟨"§ 2", "A20170005329", "5", 1⟩, ⟨"§ 2", "A20170005329", "5", 4⟩, ⟨"§ 2", "A20170005329", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20170005329", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20170005329", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20170005329", "7", 2⟩]
def expectedExtFaults_A20170005329_0 : List ParaFault := []
theorem ext_verified_A20170005329_0 : checkExtParaRefsTo DkLaw.D.A20170005329.law extRefs_A20170005329_0 = expectedExtFaults_A20170005329_0 := by decide +kernel

def extRefs_B20170013105_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "B20170013105", "7", 0⟩, ⟨"§ 20, stk. 3", "B20170013105", "9", 2⟩]
def expectedExtFaults_B20170013105_0 : List ParaFault := []
theorem ext_verified_B20170013105_0 : checkExtParaRefsTo DkLaw.D.B20170013105.law extRefs_B20170013105_0 = expectedExtFaults_B20170013105_0 := by decide +kernel

end DkLaw.C.B20170080305
