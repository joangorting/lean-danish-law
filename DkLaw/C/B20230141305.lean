import DkLaw.Basic
import DkLaw.D.A20200128129
import DkLaw.D.A20210051029

namespace DkLaw.C.B20230141305
open DkLaw

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 31, stk. 1", "A20200128129", "5", 0⟩, ⟨"§ 36", "A20200128129", "5", 0⟩, ⟨"§ 36", "A20200128129", "15", 1⟩, ⟨"§ 36", "A20200128129", "16", 1⟩, ⟨"§ 36", "A20200128129", "16", 3⟩, ⟨"§ 39", "A20200128129", "5", 0⟩, ⟨"§ 39", "A20200128129", "15", 1⟩, ⟨"§ 39", "A20200128129", "16", 1⟩, ⟨"§ 39", "A20200128129", "16", 3⟩, ⟨"§ 39", "A20200128129", "1 b", 0⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

def extRefs_A20210051029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210051029", "29", 1⟩, ⟨"§ 2, stk. 1", "A20210051029", "29", 3⟩, ⟨"§ 2, stk. 1", "A20210051029", "37", 1⟩, ⟨"§ 2, stk. 1", "A20210051029", "41", 1⟩, ⟨"§ 3, stk. 1", "A20210051029", "44", 0⟩, ⟨"§ 6, stk. 1", "A20210051029", "39", 1⟩, ⟨"§ 6, stk. 1", "A20210051029", "41", 1⟩, ⟨"§ 9, stk. 1", "A20210051029", "42", 3⟩, ⟨"§ 17, stk. 1", "A20210051029", "41", 2⟩, ⟨"§ 18, stk. 1", "A20210051029", "43", 1⟩, ⟨"§ 21, stk. 1", "A20210051029", "37", 1⟩, ⟨"§ 21, stk. 2", "A20210051029", "46", 2⟩, ⟨"§ 21, stk. 2", "A20210051029", "46", 3⟩, ⟨"§ 31, stk. 3", "A20210051029", "37", 1⟩, ⟨"§ 31, stk. 4", "A20210051029", "37", 1⟩, ⟨"§ 31, stk. 4", "A20210051029", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20210051029", "1", 6⟩, ⟨"Indledning (hjemmel)", "A20210051029", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20210051029", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20210051029", "29", 5⟩, ⟨"Indledning (hjemmel)", "A20210051029", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20210051029", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20210051029", "38", 4⟩, ⟨"Indledning (hjemmel)", "A20210051029", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20210051029", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20210051029", "42", 3⟩, ⟨"Indledning (hjemmel)", "A20210051029", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20210051029", "46", 4⟩, ⟨"Indledning (hjemmel)", "A20210051029", "65", 2⟩]
def expectedExtFaults_A20210051029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210051029 § 29, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20210051029_0 : checkExtParaRefsTo DkLaw.D.A20210051029.law extRefs_A20210051029_0 = expectedExtFaults_A20210051029_0 := by decide +kernel

end DkLaw.C.B20230141305
