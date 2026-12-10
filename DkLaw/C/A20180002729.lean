import DkLaw.Basic
import DkLaw.D.A20240078929

namespace DkLaw.C.A20180002729
open DkLaw

def extRefs_A20240078929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240078929", "2", 1⟩, ⟨"§ 7, stk. 3", "A20240078929", "1", 2⟩, ⟨"§ 8", "A20240078929", "1", 1⟩, ⟨"§ 8", "A20240078929", "1", 3⟩, ⟨"§ 8", "A20240078929", "4", 0⟩, ⟨"§ 8", "A20240078929", "5", 1⟩, ⟨"§ 8", "A20240078929", "5", 3⟩, ⟨"§ 8", "A20240078929", "5", 5⟩, ⟨"§ 8", "A20240078929", "7", 1⟩, ⟨"§ 8", "A20240078929", "7", 2⟩, ⟨"§ 8", "A20240078929", "7", 6⟩]
def expectedExtFaults_A20240078929_0 : List ParaFault := [⟨"§ 8", "A20240078929 § 1, stk. 3", "stk_out_of_range"⟩, ⟨"§ 8", "A20240078929 § 5, stk. 3", "stk_out_of_range"⟩, ⟨"§ 8", "A20240078929 § 5, stk. 5", "stk_out_of_range"⟩, ⟨"§ 8", "A20240078929 § 7, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20240078929_0 : checkExtParaRefsTo DkLaw.D.A20240078929.law extRefs_A20240078929_0 = expectedExtFaults_A20240078929_0 := by decide +kernel

end DkLaw.C.A20180002729
