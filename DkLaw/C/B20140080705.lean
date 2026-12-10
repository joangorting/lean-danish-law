import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129

namespace DkLaw.C.B20140080705
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1", "A20240001229", "7", 0⟩, ⟨"§ 2", "A20240001229", "7", 0⟩, ⟨"§ 3", "A20240001229", "7", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 1", "A20250105429", "3", 0⟩, ⟨"§ 2", "A20250105429", "3", 0⟩, ⟨"§ 3", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122129", "32", 4⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

end DkLaw.C.B20140080705
