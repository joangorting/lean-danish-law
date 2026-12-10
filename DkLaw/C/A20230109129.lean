import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240114929
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829

namespace DkLaw.C.A20230109129
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 30, stk. 5", "A20240043529", "103", 0⟩, ⟨"§ 33, stk. 3", "A20240043529", "103", 0⟩, ⟨"§ 37, stk. 5", "A20240043529", "103", 0⟩, ⟨"§ 38, stk. 5", "A20240043529", "103", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 24 a, stk. 2", "A20240114929", "37", 0⟩, ⟨"§ 24 a, stk. 2", "A20240114929", "38", 0⟩, ⟨"§ 24 a, stk. 2", "A20240114929", "40", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 78, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 78, stk. 4", "A20250129429", "152 e", 0⟩, ⟨"§ 80, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 80, stk. 5", "A20250129429", "152 e", 0⟩, ⟨"§ 98", "A20250129429", "152", 0⟩, ⟨"§ 98", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 87", "A20250129829", "1018", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 69, stk. 1", "A20260011829", "54", 1⟩, ⟨"§ 69, stk. 6", "A20260011829", "1", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20230109129
