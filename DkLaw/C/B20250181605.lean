import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20250105429
import DkLaw.D.A20250174730

namespace DkLaw.C.B20250181605
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250105429", "7", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250174730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250174730", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20250174730", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20250174730", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20250174730", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20250174730", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250174730", "12", 0⟩]
def expectedExtFaults_A20250174730_0 : List ParaFault := []
theorem ext_verified_A20250174730_0 : checkExtParaRefsTo DkLaw.D.A20250174730.law extRefs_A20250174730_0 = expectedExtFaults_A20250174730_0 := by decide +kernel

end DkLaw.C.B20250181605
