import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.B20250020905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 35, stk. 2", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 37", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 37", "A20250129429", "152", 0⟩, ⟨"§ 37", "A20250129429", "152 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 14", "A20260044229", "68 a", 0⟩, ⟨"§ 15, stk. 2", "A20260044229", "68", 3⟩, ⟨"§ 31, stk. 1", "A20260044229", "14", 5⟩, ⟨"§ 37", "A20260044229", "79", 0⟩, ⟨"§ 39", "A20260044229", "81", 6⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20250020905
