import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20250129829
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629
import DkLaw.D.A20260097029
import DkLaw.D.A20260098229

namespace DkLaw.C.B20260018805
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 10", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20250129829", "765", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "777", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 44, stk. 3", "A20260079329", "29", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20260089629", "82 a", 0⟩, ⟨"§ 23", "A20260089629", "75", 2⟩, ⟨"§ 23", "A20260089629", "13", 1⟩, ⟨"§ 23", "A20260089629", "13", 2⟩, ⟨"§ 23", "A20260089629", "14", 2⟩, ⟨"§ 23", "A20260089629", "14", 3⟩, ⟨"§ 23", "A20260089629", "14", 7⟩, ⟨"§ 23", "A20260089629", "14", 8⟩, ⟨"§ 23", "A20260089629", "19", 1⟩, ⟨"§ 42, stk. 1", "A20260089629", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "75", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "76", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "78 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "81", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "81", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "82 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "82 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "82 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "86", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "86", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "87", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "89", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "89 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "90", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "91", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "225", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "235", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "235", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "265", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 23", "A20260089629 § 14, stk. 2", "stk_out_of_range"⟩, ⟨"§ 23", "A20260089629 § 14, stk. 3", "stk_out_of_range"⟩, ⟨"§ 23", "A20260089629 § 14, stk. 7", "stk_out_of_range"⟩, ⟨"§ 23", "A20260089629 § 14, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 43, stk. 1", "A20260097029", "46", 1⟩, ⟨"§ 44, stk. 3", "A20260097029", "45", 1⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20260098229", "78", 0⟩, ⟨"§ 44, stk. 3", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20260018805
