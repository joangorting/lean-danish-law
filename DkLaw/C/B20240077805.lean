import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20240069129
import DkLaw.D.A20260095329

namespace DkLaw.C.B20240077805
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240069129", "4", 0⟩, ⟨"§ 3", "A20240069129", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240069129", "5 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7", 7⟩, ⟨"Indledning (hjemmel)", "A20240069129", "7", 9⟩, ⟨"Indledning (hjemmel)", "A20240069129", "10", 6⟩, ⟨"Indledning (hjemmel)", "A20240069129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "12 b", 0⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 6, stk. 1", "A20260095329", "8", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "8", 2⟩, ⟨"§ 6, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 m", 0⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 i", 5⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 i", 6⟩, ⟨"§ 6, stk. 3", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20240077805
