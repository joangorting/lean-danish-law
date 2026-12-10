import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20240043529
import DkLaw.D.A20240092729
import DkLaw.D.A20250053629

namespace DkLaw.C.A20250056929
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20240011629", "1 a", 0⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 26 d", "A20240043529", "51", 1⟩, ⟨"§ 26 d", "A20240043529", "51", 2⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 15 a, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 15 a, stk. 2", "A20240092729", "15", 0⟩, ⟨"§ 15 a, stk. 5", "A20240092729", "15", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250053629_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250053629", "5", 3⟩, ⟨"§ 8, stk. 2", "A20250053629", "5", 4⟩, ⟨"§ 8, stk. 2", "A20250053629", "5", 5⟩, ⟨"§ 8, stk. 4", "A20250053629", "5", 0⟩]
def expectedExtFaults_A20250053629_0 : List ParaFault := []
theorem ext_verified_A20250053629_0 : checkExtParaRefsTo DkLaw.D.A20250053629.law extRefs_A20250053629_0 = expectedExtFaults_A20250053629_0 := by decide +kernel

end DkLaw.C.A20250056929
