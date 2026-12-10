import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250067705
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20250033129", "167", 1⟩, ⟨"§ 11, stk. 2", "A20250033129", "167", 2⟩, ⟨"§ 11, stk. 2", "A20250033129", "168", 0⟩, ⟨"§ 11, stk. 2", "A20250033129", "167", 3⟩, ⟨"§ 11, stk. 4", "A20250033129", "158", 0⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 2⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 3⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 4⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 5⟩, ⟨"§ 11, stk. 5", "A20250033129", "170", 0⟩, ⟨"§ 11, stk. 5", "A20250033129", "171", 0⟩, ⟨"§ 11, stk. 6", "A20250033129", "172", 0⟩, ⟨"§ 11, stk. 6", "A20250033129", "177", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "170", 1⟩, ⟨"§ 1", "A20260043229", "170", 2⟩, ⟨"§ 1", "A20260043229", "170", 4⟩, ⟨"§ 1", "A20260043229", "170", 5⟩, ⟨"§ 7", "A20260043229", "170", 1⟩, ⟨"§ 7", "A20260043229", "170", 2⟩, ⟨"§ 7", "A20260043229", "170", 4⟩, ⟨"§ 7", "A20260043229", "170", 5⟩, ⟨"§ 8, stk. 1", "A20260043229", "143", 0⟩, ⟨"§ 9", "A20260043229", "170", 1⟩, ⟨"§ 9", "A20260043229", "170", 2⟩, ⟨"§ 9", "A20260043229", "170", 4⟩, ⟨"§ 13, stk. 1", "A20260043229", "170", 1⟩, ⟨"§ 13, stk. 1", "A20260043229", "170", 2⟩, ⟨"§ 13, stk. 1", "A20260043229", "170", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "124", 7⟩, ⟨"Indledning (hjemmel)", "A20260043229", "128", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "128", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "128 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "142", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "143", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1", "A20260043229 § 170, stk. 5", "stk_out_of_range"⟩, ⟨"§ 7", "A20260043229 § 170, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250067705
