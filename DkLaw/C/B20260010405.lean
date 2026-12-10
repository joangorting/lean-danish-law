import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329
import DkLaw.D.B20260010205
import DkLaw.D.B20260010505

namespace DkLaw.C.B20260010405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 38, stk. 1", "A20140045929", "5", 1⟩, ⟨"§ 38, stk. 1", "A20140045929", "5", 2⟩, ⟨"§ 38, stk. 2", "A20140045929", "5", 1⟩, ⟨"§ 38, stk. 2", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 7", "A20240114929", "52 a", 0⟩, ⟨"§ 10, stk. 1", "A20240114929", "13 d", 1⟩, ⟨"§ 10, stk. 1", "A20240114929", "13 f", 1⟩, ⟨"§ 10, stk. 1", "A20240114929", "13 f", 2⟩, ⟨"§ 10, stk. 1", "A20240114929", "48", 0⟩, ⟨"§ 10, stk. 1", "A20240114929", "52 b", 0⟩, ⟨"§ 10, stk. 2", "A20240114929", "13 d", 0⟩, ⟨"§ 10, stk. 2", "A20240114929", "13 f", 1⟩, ⟨"§ 17, stk. 1", "A20240114929", "52 a", 0⟩, ⟨"§ 61, stk. 1", "A20240114929", "54", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"§ 61, stk. 1", "A20240114929 § 54", "repealed_para"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1", "A20250026529", "4", 1⟩, ⟨"§ 1", "A20250026529", "4", 2⟩, ⟨"§ 1", "A20250026529", "3 a", 0⟩, ⟨"§ 2", "A20250026529", "6", 0⟩, ⟨"§ 2", "A20250026529", "6 a", 0⟩, ⟨"§ 3, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 3, stk. 1", "A20250026529", "6 a", 0⟩, ⟨"§ 3, stk. 1", "A20250026529", "6", 1⟩, ⟨"§ 3, stk. 1", "A20250026529", "6 a", 1⟩, ⟨"§ 3, stk. 3", "A20250026529", "6", 0⟩, ⟨"§ 3, stk. 3", "A20250026529", "6 a", 0⟩, ⟨"§ 7", "A20250026529", "19", 4⟩, ⟨"§ 10, stk. 1", "A20250026529", "10", 0⟩, ⟨"§ 11", "A20250026529", "1", 0⟩, ⟨"§ 20, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 20, stk. 1", "A20250026529", "4", 1⟩, ⟨"§ 20, stk. 2", "A20250026529", "4", 1⟩, ⟨"§ 20, stk. 2", "A20250026529", "4", 2⟩, ⟨"§ 23, stk. 1", "A20250026529", "6", 3⟩, ⟨"§ 23, stk. 1", "A20250026529", "6", 5⟩, ⟨"§ 23, stk. 1", "A20250026529", "6 a", 3⟩, ⟨"§ 24", "A20250026529", "6", 0⟩, ⟨"§ 24", "A20250026529", "6", 3⟩, ⟨"§ 25", "A20250026529", "6", 5⟩, ⟨"§ 25", "A20250026529", "6", 0⟩, ⟨"§ 26, stk. 1", "A20250026529", "6", 3⟩, ⟨"§ 26, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 26, stk. 2", "A20250026529", "6", 3⟩, ⟨"§ 26, stk. 3", "A20250026529", "6", 3⟩, ⟨"§ 27", "A20250026529", "6 a", 0⟩, ⟨"§ 27", "A20250026529", "6 a", 3⟩, ⟨"§ 35, stk. 1", "A20250026529", "18", 0⟩, ⟨"§ 45, stk. 1", "A20250026529", "22 a", 1⟩, ⟨"§ 52, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 52, stk. 1", "A20250026529", "4", 0⟩, ⟨"§ 52, stk. 4", "A20250026529", "6", 3⟩, ⟨"§ 52, stk. 4", "A20250026529", "6", 4⟩, ⟨"§ 53, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 53, stk. 1", "A20250026529", "6 a", 0⟩, ⟨"§ 53, stk. 3", "A20250026529", "6 a", 3⟩, ⟨"§ 57, stk. 2", "A20250026529", "6", 0⟩, ⟨"§ 57, stk. 2", "A20250026529", "42", 2⟩, ⟨"§ 58, stk. 1", "A20250026529", "3", 0⟩, ⟨"§ 58, stk. 1", "A20250026529", "3 a", 0⟩, ⟨"§ 58, stk. 2", "A20250026529", "3", 0⟩, ⟨"§ 58, stk. 2", "A20250026529", "3 a", 0⟩, ⟨"§ 59, stk. 1", "A20250026529", "3 a", 3⟩, ⟨"§ 59, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 59, stk. 3", "A20250026529", "3 a", 1⟩, ⟨"§ 59, stk. 3", "A20250026529", "2", 8⟩, ⟨"§ 60, stk. 1", "A20250026529", "11 a", 1⟩, ⟨"§ 60, stk. 1", "A20250026529", "11 a", 2⟩, ⟨"§ 60, stk. 2", "A20250026529", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20250026529", "3 a", 7⟩, ⟨"Indledning (hjemmel)", "A20250026529", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20250026529", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "15", 4⟩, ⟨"Indledning (hjemmel)", "A20250026529", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250026529", "30", 2⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := [⟨"§ 57, stk. 2", "A20250026529 § 42", "missing_para"⟩]
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 7", "A20250124329", "1", 4⟩, ⟨"§ 17, stk. 1", "A20250124329", "1", 4⟩, ⟨"§ 35, stk. 3", "A20250124329", "1", 5⟩, ⟨"§ 61, stk. 1", "A20250124329", "3 a", 1⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_B20260010205_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "B20260010205", "11", 4⟩]
def expectedExtFaults_B20260010205_0 : List ParaFault := []
theorem ext_verified_B20260010205_0 : checkExtParaRefsTo DkLaw.D.B20260010205.law extRefs_B20260010205_0 = expectedExtFaults_B20260010205_0 := by decide +kernel

def extRefs_B20260010505_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20260010505", "3", 1⟩, ⟨"§ 8, stk. 2", "B20260010505", "3", 2⟩, ⟨"§ 8, stk. 2", "B20260010505", "3", 4⟩, ⟨"§ 8, stk. 2", "B20260010505", "4", 1⟩, ⟨"§ 8, stk. 2", "B20260010505", "5", 1⟩, ⟨"§ 8, stk. 3", "B20260010505", "3", 1⟩, ⟨"§ 8, stk. 3", "B20260010505", "3", 2⟩, ⟨"§ 8, stk. 3", "B20260010505", "5", 1⟩, ⟨"§ 8, stk. 4", "B20260010505", "4", 1⟩, ⟨"§ 8, stk. 4", "B20260010505", "5", 1⟩, ⟨"§ 10, stk. 3", "B20260010505", "13", 0⟩]
def expectedExtFaults_B20260010505_0 : List ParaFault := []
theorem ext_verified_B20260010505_0 : checkExtParaRefsTo DkLaw.D.B20260010505.law extRefs_B20260010505_0 = expectedExtFaults_B20260010505_0 := by decide +kernel

end DkLaw.C.B20260010405
