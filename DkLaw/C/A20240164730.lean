import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20250124229
import DkLaw.D.A20250128629
import DkLaw.D.A20260042829

namespace DkLaw.C.A20240164730
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 5, stk. 2", "A20250026529", "2", 5⟩, ⟨"§ 13, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 13, stk. 2", "A20250026529", "2", 5⟩, ⟨"§ 13, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 13, stk. 3", "A20250026529", "2", 5⟩, ⟨"§ 13, stk. 4", "A20250026529", "2", 1⟩, ⟨"§ 13, stk. 4", "A20250026529", "2", 5⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124229_0 : List ExtParaRef := [⟨"§ 12, stk. 7", "A20250124229", "6", 0⟩]
def expectedExtFaults_A20250124229_0 : List ParaFault := []
theorem ext_verified_A20250124229_0 : checkExtParaRefsTo DkLaw.D.A20250124229.law extRefs_A20250124229_0 = expectedExtFaults_A20250124229_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 12, stk. 7", "A20250128629", "35", 6⟩, ⟨"§ 12, stk. 7", "A20250128629", "35", 7⟩, ⟨"§ 12, stk. 7", "A20250128629", "35", 8⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20260042829", "3", 1⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

end DkLaw.C.A20240164730
