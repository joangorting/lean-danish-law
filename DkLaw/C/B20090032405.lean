import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20260054429

namespace DkLaw.C.B20090032405
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200135329", "7", 7⟩, ⟨"§ 2, stk. 1", "A20200135329", "7", 8⟩, ⟨"§ 3, stk. 1", "A20200135329", "9", 2⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "9 a", 1⟩, ⟨"§ 3, stk. 1", "A20260054429", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "9 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260054429 § 9 a, stk. 5", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260054429 § 9 a, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20090032405
