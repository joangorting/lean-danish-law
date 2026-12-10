import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.B20210242405

namespace DkLaw.C.B20150124505
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20230109129", "9", 0⟩, ⟨"§ 28", "A20230109129", "113", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20230109129", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_B20210242405_0 : List ExtParaRef := [⟨"§ 28", "B20210242405", "12", 0⟩, ⟨"§ 28", "B20210242405", "16", 0⟩]
def expectedExtFaults_B20210242405_0 : List ParaFault := []
theorem ext_verified_B20210242405_0 : checkExtParaRefsTo DkLaw.D.B20210242405.law extRefs_B20210242405_0 = expectedExtFaults_B20210242405_0 := by decide +kernel

end DkLaw.C.B20150124505
