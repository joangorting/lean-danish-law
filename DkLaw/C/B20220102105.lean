import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220102105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 8, stk. 3", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "43", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "40", 2⟩, ⟨"§ 2, stk. 1", "A20250129429", "40", 3⟩, ⟨"§ 20", "A20250129429", "40", 2⟩, ⟨"§ 21, stk. 1", "A20250129429", "40", 2⟩, ⟨"§ 21, stk. 2", "A20250129429", "40", 2⟩, ⟨"§ 21, stk. 2", "A20250129429", "40", 3⟩, ⟨"§ 21, stk. 2", "A20250129429", "40 a", 7⟩, ⟨"§ 21, stk. 2", "A20250129429", "42", 2⟩, ⟨"§ 21, stk. 2", "A20250129429", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20250129429", "44", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250129829", "756", 0⟩, ⟨"§ 7, stk. 2", "A20250129829", "763", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "756", 0⟩, ⟨"§ 16, stk. 1", "A20250129829", "756", 0⟩, ⟨"§ 16, stk. 2", "A20250129829", "763", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "48", 2⟩, ⟨"§ 1", "A20260098229", "50 a", 0⟩, ⟨"§ 5", "A20260098229", "86", 2⟩, ⟨"§ 8, stk. 3", "A20260098229", "112", 0⟩, ⟨"§ 13", "A20260098229", "99", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "86", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "99", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "103", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220102105
