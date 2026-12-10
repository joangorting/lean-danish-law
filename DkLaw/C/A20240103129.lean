import DkLaw.Basic
import DkLaw.D.A20250036529
import DkLaw.D.A20250128629
import DkLaw.D.A20260028529
import DkLaw.D.A20260054429
import DkLaw.D.A20260084229

namespace DkLaw.C.A20240103129
open DkLaw

def extRefs_A20250036529_0 : List ExtParaRef := [⟨"§ 51, stk. 6", "A20250036529", "2", 2⟩]
def expectedExtFaults_A20250036529_0 : List ParaFault := []
theorem ext_verified_A20250036529_0 : checkExtParaRefsTo DkLaw.D.A20250036529.law extRefs_A20250036529_0 = expectedExtFaults_A20250036529_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 43 d, stk. 1", "A20250128629", "35 g", 0⟩, ⟨"§ 43 d, stk. 3", "A20250128629", "35 g", 0⟩, ⟨"§ 43 j, stk. 2", "A20250128629", "35 g", 1⟩, ⟨"§ 43 j, stk. 2", "A20250128629", "35 g", 2⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 25, stk. 4", "A20260028529", "19", 1⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20260054429", "73", 3⟩, ⟨"§ 31, stk. 5", "A20260054429", "71", 0⟩, ⟨"§ 51, stk. 2", "A20260054429", "6 g", 0⟩, ⟨"§ 52, stk. 1", "A20260054429", "27 c", 4⟩, ⟨"§ 55, stk. 1", "A20260054429", "6 g", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 43 f, stk. 5", "A20260084229", "33", 0⟩, ⟨"§ 43 h, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 43 i, stk. 5", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20240103129
