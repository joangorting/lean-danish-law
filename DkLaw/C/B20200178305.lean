import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250108829
import DkLaw.D.A20250109929
import DkLaw.D.A20250122229

namespace DkLaw.C.B20200178305
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 3, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 3, stk. 2", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250108829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250108829", "7", 2⟩]
def expectedExtFaults_A20250108829_0 : List ParaFault := []
theorem ext_verified_A20250108829_0 : checkExtParaRefsTo DkLaw.D.A20250108829.law extRefs_A20250108829_0 = expectedExtFaults_A20250108829_0 := by decide +kernel

def extRefs_A20250109929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109929", "5", 2⟩]
def expectedExtFaults_A20250109929_0 : List ParaFault := []
theorem ext_verified_A20250109929_0 : checkExtParaRefsTo DkLaw.D.A20250109929.law extRefs_A20250109929_0 = expectedExtFaults_A20250109929_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250122229", "18", 2⟩, ⟨"§ 3, stk. 1", "A20250122229", "22", 0⟩, ⟨"§ 3, stk. 1", "A20250122229", "25", 3⟩, ⟨"Indledning (hjemmel)", "A20250122229", "52", 2⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

end DkLaw.C.B20200178305
