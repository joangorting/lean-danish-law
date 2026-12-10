import DkLaw.Basic
import DkLaw.D.A20180069030
import DkLaw.D.A20230027129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20250119405
open DkLaw

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 12, stk. 6", "A20180069030", "5", 1⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 8, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 8, stk. 3", "A20230027129", "4", 2⟩, ⟨"§ 9, stk. 1", "A20230027129", "4", 3⟩, ⟨"§ 9, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 9, stk. 3", "A20230027129", "4", 3⟩, ⟨"§ 9, stk. 3", "A20230027129", "4", 2⟩, ⟨"§ 15, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 16", "A20230027129", "4 e", 1⟩, ⟨"§ 18, stk. 1", "A20230027129", "4", 3⟩, ⟨"§ 19", "A20230027129", "4", 3⟩, ⟨"§ 21, stk. 1", "A20230027129", "4", 8⟩, ⟨"§ 21, stk. 2", "A20230027129", "4", 3⟩, ⟨"§ 21, stk. 2", "A20230027129", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4", 8⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4", 10⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4 e", 3⟩, ⟨"Indledning (hjemmel)", "A20230027129", "19 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230027129", "21", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230027129 § 4, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250128629", "12 a", 1⟩, ⟨"§ 5, stk. 1", "A20250128629", "12 a", 2⟩, ⟨"§ 15, stk. 1", "A20250128629", "37 d", 1⟩, ⟨"§ 20", "A20250128629", "37 e", 2⟩, ⟨"§ 20", "A20250128629", "37 e", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "12 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "37 e", 5⟩, ⟨"Indledning (hjemmel)", "A20250128629", "41 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "44 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "45 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20250119405
