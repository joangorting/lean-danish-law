import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240141929
import DkLaw.D.A20250057029
import DkLaw.D.A20260040229

namespace DkLaw.C.B20180075305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20140045929", "5", 0⟩, ⟨"§ 13, stk. 1", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240141929_0 : List ExtParaRef := [⟨"§ 1", "A20240141929", "3", 0⟩, ⟨"§ 1", "A20240141929", "3", 4⟩, ⟨"§ 2, stk. 1", "A20240141929", "8", 2⟩, ⟨"§ 2, stk. 2", "A20240141929", "20", 2⟩, ⟨"§ 4, stk. 2", "A20240141929", "14", 0⟩, ⟨"§ 4, stk. 2", "A20240141929", "8", 5⟩, ⟨"§ 4, stk. 2", "A20240141929", "8", 6⟩, ⟨"§ 4, stk. 2", "A20240141929", "22", 0⟩, ⟨"§ 6, stk. 1", "A20240141929", "9 a", 1⟩, ⟨"§ 6, stk. 3", "A20240141929", "22", 3⟩, ⟨"§ 7, stk. 1", "A20240141929", "9 a", 2⟩, ⟨"§ 7, stk. 2", "A20240141929", "22", 3⟩, ⟨"§ 8, stk. 1", "A20240141929", "9 a", 3⟩, ⟨"§ 9, stk. 1", "A20240141929", "5 a", 1⟩, ⟨"§ 11, stk. 1", "A20240141929", "9 b", 0⟩, ⟨"§ 11, stk. 2", "A20240141929", "5 a", 0⟩, ⟨"§ 14, stk. 1", "A20240141929", "8", 4⟩, ⟨"§ 14, stk. 2", "A20240141929", "2 c", 0⟩, ⟨"§ 14, stk. 4", "A20240141929", "8", 4⟩, ⟨"§ 14, stk. 5", "A20240141929", "19", 0⟩, ⟨"§ 14, stk. 6", "A20240141929", "16", 0⟩, ⟨"§ 14, stk. 7", "A20240141929", "19", 0⟩, ⟨"§ 15, stk. 1", "A20240141929", "8", 3⟩, ⟨"§ 22", "A20240141929", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20240141929", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20240141929", "23", 1⟩]
def expectedExtFaults_A20240141929_0 : List ParaFault := []
theorem ext_verified_A20240141929_0 : checkExtParaRefsTo DkLaw.D.A20240141929.law extRefs_A20240141929_0 = expectedExtFaults_A20240141929_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20250057029", "148", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260040229", "135", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20180075305
