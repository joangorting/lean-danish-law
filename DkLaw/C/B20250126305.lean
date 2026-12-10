import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20260043329
import DkLaw.D.B20250045405

namespace DkLaw.C.B20250126305
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 1", "A20250005230", "8", 0⟩, ⟨"§ 1", "A20250005230", "36", 0⟩, ⟨"§ 1", "A20250005230", "37", 0⟩, ⟨"§ 15, stk. 3", "A20250005230", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20250005230", "36", 4⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20260043329", "26", 1⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_B20250045405_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20250045405", "7", 2⟩]
def expectedExtFaults_B20250045405_0 : List ParaFault := []
theorem ext_verified_B20250045405_0 : checkExtParaRefsTo DkLaw.D.B20250045405.law extRefs_B20250045405_0 = expectedExtFaults_B20250045405_0 := by decide +kernel

end DkLaw.C.B20250126305
