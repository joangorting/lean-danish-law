import DkLaw.Basic
import DkLaw.D.A20130045830

namespace DkLaw.C.B20190046905
open DkLaw

def extRefs_A20130045830_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130045830", "8", 9⟩, ⟨"§ 1, stk. 2", "A20130045830", "8", 5⟩, ⟨"§ 2, stk. 1", "A20130045830", "5", 4⟩, ⟨"§ 2, stk. 3", "A20130045830", "4", 0⟩, ⟨"§ 2, stk. 3", "A20130045830", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20130045830", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20130045830", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20130045830", "8", 9⟩]
def expectedExtFaults_A20130045830_0 : List ParaFault := []
theorem ext_verified_A20130045830_0 : checkExtParaRefsTo DkLaw.D.A20130045830.law extRefs_A20130045830_0 = expectedExtFaults_A20130045830_0 := by decide +kernel

end DkLaw.C.B20190046905
