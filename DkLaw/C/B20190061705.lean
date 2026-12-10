import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20190061705
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240103129", "41", 0⟩, ⟨"§ 6, stk. 3", "A20240103129", "42", 2⟩, ⟨"§ 6, stk. 3", "A20240103129", "42", 5⟩, ⟨"§ 7", "A20240103129", "41", 2⟩, ⟨"§ 8, stk. 1", "A20240103129", "41", 4⟩, ⟨"§ 9, stk. 2", "A20240103129", "41", 4⟩, ⟨"§ 11, stk. 1", "A20240103129", "41", 4⟩, ⟨"§ 11, stk. 3", "A20240103129", "41", 4⟩, ⟨"§ 12, stk. 2", "A20240103129", "41", 4⟩, ⟨"§ 15, stk. 1", "A20240103129", "35 f", 0⟩, ⟨"§ 17, stk. 3", "A20240103129", "51", 2⟩, ⟨"§ 22, stk. 2", "A20240103129", "41", 0⟩, ⟨"§ 23, stk. 1", "A20240103129", "35 a", 0⟩, ⟨"§ 23, stk. 1", "A20240103129", "35 b", 0⟩, ⟨"§ 23, stk. 1", "A20240103129", "36", 0⟩, ⟨"§ 23, stk. 1", "A20240103129", "42", 0⟩, ⟨"§ 23, stk. 2", "A20240103129", "35 a", 0⟩, ⟨"§ 23, stk. 2", "A20240103129", "42", 0⟩, ⟨"§ 23, stk. 3", "A20240103129", "35 a", 0⟩, ⟨"§ 23, stk. 3", "A20240103129", "42", 0⟩, ⟨"§ 27, stk. 2", "A20240103129", "41", 4⟩, ⟨"§ 27, stk. 2", "A20240103129", "41", 3⟩, ⟨"§ 28, stk. 2", "A20240103129", "41", 4⟩, ⟨"§ 29, stk. 1", "A20240103129", "35 f", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 f", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 f", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 f", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "39", 8⟩, ⟨"Indledning (hjemmel)", "A20240103129", "41", 6⟩, ⟨"Indledning (hjemmel)", "A20240103129", "42", 8⟩, ⟨"Indledning (hjemmel)", "A20240103129", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "53", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "61", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "65", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103129 § 35 f, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 16", "A20260054429", "85 a", 2⟩, ⟨"§ 27, stk. 4", "A20260054429", "85 a", 2⟩, ⟨"§ 28, stk. 4", "A20260054429", "85 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20190061705
