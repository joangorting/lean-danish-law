import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20240124329
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.A20250001729
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 10 g, stk. 3", "A20200014529", "12", 1⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240124329", "25", 2⟩, ⟨"§ 2 a, stk. 1", "A20240124329", "14 a", 2⟩, ⟨"§ 2 a, stk. 1", "A20240124329", "14 a", 3⟩, ⟨"§ 2 a, stk. 4", "A20240124329", "14 a", 2⟩, ⟨"§ 2 a, stk. 4", "A20240124329", "14 a", 3⟩, ⟨"§ 7 a, stk. 2", "A20240124329", "41", 1⟩, ⟨"§ 7 a, stk. 2", "A20240124329", "10 a", 0⟩, ⟨"§ 7 a, stk. 2", "A20240124329", "12 a", 0⟩, ⟨"§ 7 a, stk. 2", "A20240124329", "29 a", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 14, stk. 2", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 10 f, stk. 3", "A20260043229", "355", 0⟩, ⟨"§ 10 g, stk. 1", "A20260043229", "10", 2⟩, ⟨"§ 10 g, stk. 1", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 5 a, stk. 1", "A20260044529", "143", 1⟩, ⟨"§ 5 a, stk. 2", "A20260044529", "143", 1⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.A20250001729
