import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20220002929
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929
import DkLaw.D.A20250129429
import DkLaw.D.A20260084929

namespace DkLaw.C.A20250036429
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20190112129", "9", 0⟩, ⟨"§ 16, stk. 6", "A20190112129", "9", 0⟩, ⟨"§ 16, stk. 7", "A20190112129", "9", 0⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20220002929", "4", 0⟩, ⟨"§ 14, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 14, stk. 2", "A20220002929", "15", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20250060429", "32 a", 0⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20250064929", "3", 1⟩, ⟨"§ 3, stk. 4", "A20250064929", "3", 3⟩, ⟨"§ 3, stk. 4", "A20250064929", "3", 5⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20260084929", "4", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20250036429
