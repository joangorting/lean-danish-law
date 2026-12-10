import DkLaw.Basic
import DkLaw.D.A20180069030
import DkLaw.D.A20230027129
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260089505
open DkLaw

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20180069030", "5", 1⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 14, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 14, stk. 3", "A20230027129", "4", 2⟩, ⟨"§ 15, stk. 1", "A20230027129", "4", 3⟩, ⟨"§ 15, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 15, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 15, stk. 3", "A20230027129", "4", 2⟩, ⟨"§ 18, stk. 1", "A20230027129", "4", 2⟩, ⟨"§ 22, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 23", "A20230027129", "4 e", 1⟩, ⟨"§ 25, stk. 1", "A20230027129", "4", 3⟩, ⟨"§ 25, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 26", "A20230027129", "4", 3⟩, ⟨"§ 26", "A20230027129", "4 a", 1⟩, ⟨"§ 61, stk. 1", "A20230027129", "4", 8⟩, ⟨"§ 61, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 61, stk. 2", "A20230027129", "4", 4⟩, ⟨"§ 61, stk. 2", "A20230027129", "4", 5⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4", 8⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4", 10⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4 e", 3⟩, ⟨"Indledning (hjemmel)", "A20230027129", "19 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230027129", "21", 2⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230027129 § 4, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 51, stk. 1", "A20240103129", "52", 0⟩, ⟨"§ 53, stk. 1", "A20240103129", "52", 0⟩, ⟨"§ 63", "A20240103129", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "70", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 4", "A20260054429", "5", 1⟩, ⟨"§ 4", "A20260054429", "5", 0⟩, ⟨"§ 5, stk. 3", "A20260054429", "27 c", 1⟩, ⟨"§ 8, stk. 2", "A20260054429", "73 a", 0⟩, ⟨"§ 9, stk. 2", "A20260054429", "73 a", 0⟩, ⟨"§ 12", "A20260054429", "27 c", 1⟩, ⟨"§ 18, stk. 2", "A20260054429", "27 a", 1⟩, ⟨"§ 20, stk. 2", "A20260054429", "28", 2⟩, ⟨"§ 22, stk. 1", "A20260054429", "71", 1⟩, ⟨"§ 27, stk. 1", "A20260054429", "71 a", 1⟩, ⟨"§ 27, stk. 3", "A20260054429", "71 a", 1⟩, ⟨"§ 27, stk. 3", "A20260054429", "71 a", 2⟩, ⟨"§ 27, stk. 4", "A20260054429", "71 a", 2⟩, ⟨"§ 27, stk. 5", "A20260054429", "51", 1⟩, ⟨"§ 27, stk. 5", "A20260054429", "71 a", 3⟩, ⟨"§ 30, stk. 1", "A20260054429", "27 a", 2⟩, ⟨"§ 35, stk. 1", "A20260054429", "27 a", 2⟩, ⟨"§ 35, stk. 3", "A20260054429", "73 a", 0⟩, ⟨"§ 36, stk. 1", "A20260054429", "27 c", 2⟩, ⟨"§ 36, stk. 3", "A20260054429", "73 a", 0⟩, ⟨"§ 38, stk. 1", "A20260054429", "27 c", 2⟩, ⟨"§ 39, stk. 3", "A20260054429", "27 a", 2⟩, ⟨"§ 39, stk. 3", "A20260054429", "27 c", 2⟩, ⟨"§ 40, stk. 1", "A20260054429", "27 a", 3⟩, ⟨"§ 48, stk. 1", "A20260054429", "27 b", 1⟩, ⟨"§ 49, stk. 5", "A20260054429", "27 a", 0⟩, ⟨"§ 60, stk. 1", "A20260054429", "73", 1⟩, ⟨"§ 63", "A20260054429", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "20", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "26", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "27 c", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "27 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "27 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "47 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 a", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260089505
