import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240078105
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "93", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20250129429", "73", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "119", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "121", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "123", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "180", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "182", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "210", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "213", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "215", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "64", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250129829", "1011", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260098229", "13", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "12", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "12", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240078105
