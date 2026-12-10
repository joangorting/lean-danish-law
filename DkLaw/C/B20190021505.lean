import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20190021505
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 2", "A20240001229", "37", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "28 b", 1⟩, ⟨"§ 1, stk. 1", "A20260046529", "28 b", 4⟩, ⟨"§ 4, stk. 1", "A20260046529", "20", 0⟩, ⟨"§ 8", "A20260046529", "28 b", 4⟩, ⟨"§ 9, stk. 1", "A20260046529", "28 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 b", 10⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 b", 11⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "22", 1⟩, ⟨"§ 1, stk. 1", "A20260054429", "46", 1⟩, ⟨"§ 4, stk. 1", "A20260054429", "46", 2⟩, ⟨"§ 4, stk. 1", "A20260054429", "69", 0⟩, ⟨"§ 7", "A20260054429", "46", 2⟩, ⟨"§ 8", "A20260054429", "46", 2⟩, ⟨"§ 9, stk. 1", "A20260054429", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "46", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20190021505
