import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260121105
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 9", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 1, stk. 3", "A20230109129", "109", 2⟩, ⟨"§ 1, stk. 3", "A20230109129", "109", 3⟩, ⟨"§ 1, stk. 3", "A20230109129", "109", 4⟩, ⟨"§ 1, stk. 3", "A20230109129", "111", 2⟩, ⟨"§ 4", "A20230109129", "111", 9⟩, ⟨"§ 5", "A20230109129", "109", 2⟩, ⟨"§ 5", "A20230109129", "109", 3⟩, ⟨"§ 5", "A20230109129", "109", 4⟩, ⟨"§ 6", "A20230109129", "111", 2⟩, ⟨"§ 7", "A20230109129", "109", 2⟩, ⟨"§ 7", "A20230109129", "109", 3⟩, ⟨"§ 7", "A20230109129", "109", 4⟩, ⟨"§ 7", "A20230109129", "111", 2⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"§ 4", "A20230109129 § 111, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260121105
