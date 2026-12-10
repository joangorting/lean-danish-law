import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20250026529
import DkLaw.D.A20250128629
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20250124229
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 6", "A20210006329", "15", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 7", "A20250026529", "18", 0⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20250128629", "35", 5⟩, ⟨"§ 4, stk. 3", "A20250128629", "35", 6⟩, ⟨"§ 4, stk. 3", "A20250128629", "35", 7⟩, ⟨"§ 4, stk. 3", "A20250128629", "35", 8⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046529", "23 l", 1⟩, ⟨"§ 2, stk. 1", "A20260046529", "23 m", 1⟩, ⟨"§ 2, stk. 1", "A20260046529", "23 m", 6⟩, ⟨"§ 2, stk. 2", "A20260046529", "23 l", 1⟩, ⟨"§ 2, stk. 2", "A20260046529", "23 m", 1⟩, ⟨"§ 2, stk. 2", "A20260046529", "23 m", 6⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "37", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "37 a", 1⟩, ⟨"§ 2, stk. 1", "A20260054429", "37 a", 6⟩, ⟨"§ 2, stk. 2", "A20260054429", "37", 1⟩, ⟨"§ 2, stk. 2", "A20260054429", "37 a", 1⟩, ⟨"§ 2, stk. 2", "A20260054429", "37 a", 6⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20250124229
