import DkLaw.Basic
import DkLaw.D.A20160115629
import DkLaw.D.A20250101729

namespace DkLaw.C.B20260087605
open DkLaw

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"§ 4", "A20160115629", "21", 2⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := []
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 3", "A20250101729", "19", 1⟩, ⟨"§ 3", "A20250101729", "19", 5⟩, ⟨"§ 3", "A20250101729", "38", 1⟩, ⟨"§ 5, stk. 2", "A20250101729", "13", 2⟩, ⟨"§ 5, stk. 2", "A20250101729", "13 a", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "13 b", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "13 c", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "13 d", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "14", 1⟩, ⟨"§ 5, stk. 2", "A20250101729", "14", 2⟩, ⟨"§ 5, stk. 2", "A20250101729", "14", 4⟩, ⟨"§ 5, stk. 2", "A20250101729", "17 b", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "18", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "35", 0⟩, ⟨"§ 5, stk. 2", "A20250101729", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20260087605
