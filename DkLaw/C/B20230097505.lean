import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20240011629
import DkLaw.D.A20240043529
import DkLaw.D.A20250011629
import DkLaw.D.A20250057029

namespace DkLaw.C.B20230097505
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240011629", "1 a", 0⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240043529", "130", 1⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20250011629", "126", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250057029", "1 a", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

end DkLaw.C.B20230097505
