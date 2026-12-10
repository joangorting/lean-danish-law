import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220101505
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20240101429", "12", 2⟩, ⟨"§ 5, stk. 3", "A20240101429", "12", 3⟩, ⟨"§ 5, stk. 3", "A20240101429", "12", 4⟩, ⟨"§ 5, stk. 3", "A20240101429", "13", 2⟩, ⟨"§ 5, stk. 3", "A20240101429", "13", 4⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20250129429", "73", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "119", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "121", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "123", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "180", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "182", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "210", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "213", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "215", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "215 a", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "64", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250129829", "986", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260098229", "13", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "12", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "93", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220101505
