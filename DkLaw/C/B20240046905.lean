import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20240043529

namespace DkLaw.C.B20240046905
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1", "A20230109129", "38 a", 3⟩, ⟨"§ 11, stk. 1", "A20230109129", "38 k", 2⟩, ⟨"§ 15, stk. 1", "A20230109129", "38 a", 1⟩, ⟨"§ 15, stk. 1", "A20230109129", "38 a", 2⟩, ⟨"§ 17, stk. 1", "A20230109129", "38 a", 4⟩, ⟨"§ 17, stk. 1", "A20230109129", "1", 3⟩, ⟨"§ 18, stk. 2", "A20230109129", "38 m", 0⟩, ⟨"§ 18, stk. 2", "A20230109129", "38 h", 1⟩, ⟨"§ 18, stk. 2", "A20230109129", "38 h", 2⟩, ⟨"§ 18, stk. 2", "A20230109129", "38 i", 0⟩, ⟨"§ 18, stk. 3", "A20230109129", "38 m", 2⟩, ⟨"§ 18, stk. 3", "A20230109129", "38 i", 3⟩, ⟨"§ 19", "A20230109129", "115 a", 1⟩, ⟨"§ 19", "A20230109129", "115 a", 2⟩, ⟨"§ 19", "A20230109129", "115 a", 3⟩, ⟨"§ 20", "A20230109129", "38 o", 0⟩, ⟨"§ 21", "A20230109129", "38 l", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "38 a", 5⟩, ⟨"Indledning (hjemmel)", "A20230109129", "38 h", 8⟩, ⟨"Indledning (hjemmel)", "A20230109129", "38 k", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "38 p", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "38 q", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "115 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "119", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 1", "A20240043529", "17 a", 3⟩, ⟨"§ 11, stk. 1", "A20240043529", "17 k", 2⟩, ⟨"§ 17, stk. 1", "A20240043529", "17 a", 4⟩, ⟨"§ 17, stk. 1", "A20240043529", "1", 0⟩, ⟨"§ 18, stk. 2", "A20240043529", "17 m", 0⟩, ⟨"§ 18, stk. 2", "A20240043529", "17 h", 1⟩, ⟨"§ 18, stk. 2", "A20240043529", "17 h", 2⟩, ⟨"§ 18, stk. 2", "A20240043529", "17 i", 0⟩, ⟨"§ 18, stk. 2", "A20240043529", "17", 0⟩, ⟨"§ 18, stk. 3", "A20240043529", "17 m", 2⟩, ⟨"§ 18, stk. 3", "A20240043529", "17 i", 3⟩, ⟨"§ 19", "A20240043529", "132", 6⟩, ⟨"§ 19", "A20240043529", "132", 7⟩, ⟨"§ 19", "A20240043529", "132", 8⟩, ⟨"§ 20", "A20240043529", "17 o", 0⟩, ⟨"§ 21", "A20240043529", "17 l", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "17 a", 5⟩, ⟨"Indledning (hjemmel)", "A20240043529", "17 h", 8⟩, ⟨"Indledning (hjemmel)", "A20240043529", "17 k", 5⟩, ⟨"Indledning (hjemmel)", "A20240043529", "17 p", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "17 q", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20240043529", "131", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "132", 9⟩, ⟨"Indledning (hjemmel)", "A20240043529", "135", 2⟩, ⟨"Indledning (hjemmel)", "A20240043529", "135", 3⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

end DkLaw.C.B20240046905
