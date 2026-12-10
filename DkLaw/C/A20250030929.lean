import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250030929
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 13", "A20240104029", "18", 0⟩, ⟨"§ 13", "A20240104029", "19", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250060429", "32 a", 0⟩, ⟨"§ 2, stk. 4", "A20250060429", "32 a", 0⟩, ⟨"§ 6, stk. 5", "A20250060429", "11", 5⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250064929", "1 a", 0⟩, ⟨"§ 6, stk. 5", "A20250064929", "10", 5⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250030929
