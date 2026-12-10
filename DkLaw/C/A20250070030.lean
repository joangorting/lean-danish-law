import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124229
import DkLaw.D.A20250128629
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.A20250070030
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2", "A20240114929", "3", 1⟩, ⟨"§ 3, stk. 2", "A20240114929", "3", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 2", "A20250026529", "2", 1⟩, ⟨"§ 2", "A20250026529", "2", 5⟩, ⟨"§ 3, stk. 3", "A20250026529", "2", 5⟩, ⟨"§ 3, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 3, stk. 3", "A20250026529", "18", 0⟩, ⟨"§ 4, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 4, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 4, stk. 2", "A20250026529", "18", 0⟩, ⟨"§ 5, stk. 2", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124229_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20250124229", "2", 3⟩, ⟨"§ 8, stk. 7", "A20250124229", "7", 0⟩, ⟨"§ 8, stk. 7", "A20250124229", "6", 0⟩]
def expectedExtFaults_A20250124229_0 : List ParaFault := []
theorem ext_verified_A20250124229_0 : checkExtParaRefsTo DkLaw.D.A20250124229.law extRefs_A20250124229_0 = expectedExtFaults_A20250124229_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20250128629", "35", 6⟩, ⟨"§ 8, stk. 7", "A20250128629", "35", 7⟩, ⟨"§ 8, stk. 7", "A20250128629", "35", 8⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260042829", "3", 1⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20260046529", "23 l", 10⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20260054429", "37", 1⟩, ⟨"§ 8, stk. 7", "A20260054429", "37 a", 1⟩, ⟨"§ 8, stk. 7", "A20260054429", "37 a", 6⟩, ⟨"§ 8, stk. 7", "A20260054429", "37", 10⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20250070030
