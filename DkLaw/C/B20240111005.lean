import DkLaw.Basic
import DkLaw.D.A20130027929
import DkLaw.D.A20130060330
import DkLaw.D.A20150123829
import DkLaw.D.A20230039529
import DkLaw.D.A20240046029
import DkLaw.D.A20250104629
import DkLaw.D.A20250105429
import DkLaw.D.A20250122829
import DkLaw.D.A20250129829
import DkLaw.D.A20260038129
import DkLaw.D.A20260065829
import DkLaw.D.A20260079329
import DkLaw.D.A20260094029
import DkLaw.D.A20260098229
import DkLaw.D.A20260098429

namespace DkLaw.C.B20240111005
open DkLaw

def extRefs_A20130027929_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20130027929", "19", 0⟩, ⟨"§ 17, stk. 1", "A20130027929", "22", 0⟩]
def expectedExtFaults_A20130027929_0 : List ParaFault := []
theorem ext_verified_A20130027929_0 : checkExtParaRefsTo DkLaw.D.A20130027929.law extRefs_A20130027929_0 = expectedExtFaults_A20130027929_0 := by decide +kernel

def extRefs_A20130060330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130060330", "5", 2⟩]
def expectedExtFaults_A20130060330_0 : List ParaFault := []
theorem ext_verified_A20130060330_0 : checkExtParaRefsTo DkLaw.D.A20130060330.law extRefs_A20130060330_0 = expectedExtFaults_A20130060330_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 50, stk. 6", "A20150123829", "23", 2⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20230039529", "52", 0⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20240046029", "48", 5⟩, ⟨"§ 18, stk. 1", "A20240046029", "48", 5⟩, ⟨"§ 44, stk. 3", "A20240046029", "61", 0⟩, ⟨"§ 44, stk. 3", "A20240046029", "62 a", 0⟩, ⟨"§ 44, stk. 3", "A20240046029", "63", 0⟩, ⟨"§ 44, stk. 3", "A20240046029", "62 b", 0⟩, ⟨"§ 46", "A20240046029", "62", 3⟩, ⟨"§ 46", "A20240046029", "62 a", 3⟩, ⟨"§ 46", "A20240046029", "62 a", 4⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 44, stk. 3", "A20240046029 § 62 b", "repealed_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250104629", "11", 1⟩, ⟨"§ 17, stk. 1", "A20250104629", "11", 2⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20250105429", "4", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 11, stk. 6", "A20250129829", "509", 0⟩, ⟨"§ 14, stk. 7", "A20250129829", "509", 0⟩, ⟨"§ 18, stk. 8", "A20250129829", "509", 0⟩, ⟨"§ 28", "A20250129829", "509", 0⟩, ⟨"§ 28", "A20250129829", "18", 2⟩, ⟨"§ 37, stk. 1", "A20250129829", "903", 1⟩, ⟨"§ 37, stk. 1", "A20250129829", "910", 0⟩, ⟨"§ 37, stk. 1", "A20250129829", "932", 1⟩, ⟨"§ 37, stk. 1", "A20250129829", "932", 2⟩, ⟨"§ 37, stk. 2", "A20250129829", "911", 2⟩, ⟨"§ 37, stk. 2", "A20250129829", "911", 3⟩, ⟨"§ 37, stk. 2", "A20250129829", "932", 3⟩, ⟨"§ 38, stk. 2", "A20250129829", "986", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "997", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "1013", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260038129", "66 k", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260065829", "45", 1⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 17, stk. 1", "A20260079329", "23", 0⟩, ⟨"§ 17, stk. 1", "A20260079329", "24", 0⟩, ⟨"§ 17, stk. 1", "A20260079329", "25", 0⟩, ⟨"§ 17, stk. 1", "A20260079329", "68", 0⟩, ⟨"§ 17, stk. 1", "A20260079329", "69 j", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 17, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 17, stk. 1", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 17, stk. 1", "A20260079329 § 24", "repealed_para"⟩, ⟨"§ 17, stk. 1", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 17, stk. 1", "A20260079329 § 68", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 6", "A20260094029", "10 b", 1⟩, ⟨"§ 7, stk. 1", "A20260094029", "4", 2⟩, ⟨"§ 7, stk. 6", "A20260094029", "4", 7⟩, ⟨"§ 8, stk. 3", "A20260094029", "2", 11⟩, ⟨"§ 8, stk. 3", "A20260094029", "2", 12⟩, ⟨"§ 9, stk. 1", "A20260094029", "1", 1⟩, ⟨"§ 9, stk. 1", "A20260094029", "5", 1⟩, ⟨"§ 9, stk. 4", "A20260094029", "5", 1⟩, ⟨"§ 10", "A20260094029", "5", 1⟩, ⟨"§ 14, stk. 2", "A20260094029", "10", 0⟩, ⟨"§ 14, stk. 12", "A20260094029", "10", 7⟩, ⟨"§ 28", "A20260094029", "2", 3⟩, ⟨"§ 33, stk. 2", "A20260094029", "10", 7⟩, ⟨"§ 43", "A20260094029", "18", 0⟩, ⟨"§ 46", "A20260094029", "12", 2⟩, ⟨"§ 48", "A20260094029", "4", 0⟩, ⟨"§ 48", "A20260094029", "18 j", 1⟩, ⟨"§ 49, stk. 1", "A20260094029", "4", 1⟩, ⟨"§ 50, stk. 4", "A20260094029", "4", 0⟩, ⟨"§ 50, stk. 4", "A20260094029", "18 j", 2⟩, ⟨"§ 50, stk. 5", "A20260094029", "7", 1⟩, ⟨"§ 50, stk. 5", "A20260094029", "7", 2⟩, ⟨"§ 50, stk. 6", "A20260094029", "16", 1⟩, ⟨"§ 51, stk. 1", "A20260094029", "5", 1⟩, ⟨"§ 52, stk. 1", "A20260094029", "5", 1⟩, ⟨"§ 52, stk. 3", "A20260094029", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260094029", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20260094029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260094029", "16", 9⟩, ⟨"Indledning (hjemmel)", "A20260094029", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260094029", "18 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260094029", "18 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260094029", "18 j", 6⟩, ⟨"Indledning (hjemmel)", "A20260094029", "18 l", 4⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260098229", "91", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "92", 1⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 44, stk. 3", "A20260098429", "30", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20240111005
