import DkLaw.Basic
import DkLaw.D.A20200038929
import DkLaw.D.A20220022129

namespace DkLaw.C.B20180135705
open DkLaw

def extRefs_A20200038929_0 : List ExtParaRef := [⟨"§ 1", "A20200038929", "1", 3⟩, ⟨"§ 2", "A20200038929", "1", 2⟩, ⟨"§ 6, stk. 1", "A20200038929", "1", 3⟩, ⟨"§ 6, stk. 2", "A20200038929", "1", 3⟩, ⟨"§ 14, stk. 1", "A20200038929", "3", 3⟩, ⟨"§ 23, stk. 3", "A20200038929", "5", 1⟩, ⟨"§ 23, stk. 4", "A20200038929", "5", 2⟩, ⟨"§ 26", "A20200038929", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20200038929", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20200038929", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20200038929", "6", 0⟩]
def expectedExtFaults_A20200038929_0 : List ParaFault := [⟨"§ 14, stk. 1", "A20200038929 § 3, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20200038929_0 : checkExtParaRefsTo DkLaw.D.A20200038929.law extRefs_A20200038929_0 = expectedExtFaults_A20200038929_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 9⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20180135705
