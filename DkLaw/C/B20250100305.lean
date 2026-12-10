import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20250129429
import DkLaw.D.A20260095329
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250100305
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 1", "A20240101429", "12", 2⟩, ⟨"§ 1", "A20240101429", "12", 3⟩, ⟨"§ 1", "A20240101429", "12", 4⟩, ⟨"§ 1", "A20240101429", "13", 2⟩, ⟨"§ 1", "A20240101429", "13", 4⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250129429", "81 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "8", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "8", 2⟩, ⟨"§ 2, stk. 1", "A20260095329", "21 b", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "26 c", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "31", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "53 a", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "32 b", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "49 b", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "31", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260098229", "75 a", 0⟩, ⟨"§ 8, stk. 1", "A20260098229", "8", 0⟩, ⟨"§ 10", "A20260098229", "77", 2⟩, ⟨"§ 11", "A20260098229", "75 a", 1⟩, ⟨"§ 12, stk. 1", "A20260098229", "77", 2⟩, ⟨"§ 14, stk. 1", "A20260098229", "77", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "75 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250100305
