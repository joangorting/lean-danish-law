import DkLaw.Basic
import DkLaw.D.A20250001729
import DkLaw.D.A20260043229
import DkLaw.D.A20260066729
import DkLaw.D.A20260066829
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230134605
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20250001729", "8 k", 0⟩, ⟨"§ 12", "A20250001729", "5 a", 5⟩, ⟨"§ 14", "A20250001729", "5 b", 3⟩, ⟨"§ 14", "A20250001729", "5 c", 1⟩, ⟨"§ 14", "A20250001729", "5 c", 2⟩, ⟨"§ 14", "A20250001729", "5 c", 8⟩, ⟨"§ 17, stk. 1", "A20250001729", "9", 4⟩, ⟨"§ 21, stk. 3", "A20250001729", "9", 8⟩, ⟨"§ 22", "A20250001729", "5 a", 10⟩, ⟨"Indledning (hjemmel)", "A20250001729", "9 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250001729", "14 a", 2⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 12", "A20260066729", "63", 0⟩, ⟨"§ 14", "A20260066729", "63", 0⟩, ⟨"§ 17, stk. 1", "A20260066729", "66", 4⟩, ⟨"§ 21, stk. 3", "A20260066729", "63", 0⟩, ⟨"§ 22", "A20260066729", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "67", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 11", "A20260066829", "3", 0⟩, ⟨"§ 21, stk. 1", "A20260066829", "3", 0⟩, ⟨"§ 27, stk. 2", "A20260066829", "3", 0⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20260097629", "25 l", 0⟩, ⟨"§ 12", "A20260097629", "24 b", 4⟩, ⟨"§ 12", "A20260097629", "24 b", 5⟩, ⟨"§ 14", "A20260097629", "24 c", 3⟩, ⟨"§ 14", "A20260097629", "24 d", 1⟩, ⟨"§ 14", "A20260097629", "24 d", 2⟩, ⟨"§ 14", "A20260097629", "24 d", 8⟩, ⟨"§ 17, stk. 1", "A20260097629", "25 p", 4⟩, ⟨"§ 21, stk. 3", "A20260097629", "24 d", 9⟩, ⟨"§ 21, stk. 3", "A20260097629", "25 p", 8⟩, ⟨"§ 22", "A20260097629", "24 b", 9⟩, ⟨"Indledning (hjemmel)", "A20260097629", "25 q", 4⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230134605
