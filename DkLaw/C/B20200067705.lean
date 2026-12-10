import DkLaw.Basic
import DkLaw.D.A20260042729
import DkLaw.D.B20190000705

namespace DkLaw.C.B20200067705
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1", "A20260042729", "2", 1⟩, ⟨"§ 2, stk. 1", "A20260042729", "53", 0⟩, ⟨"§ 2, stk. 1", "A20260042729", "51", 0⟩, ⟨"§ 2, stk. 1", "A20260042729", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20260042729", "49", 5⟩, ⟨"Indledning (hjemmel)", "A20260042729", "102", 4⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 9⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_B20190000705_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20190000705", "7", 0⟩, ⟨"§ 6, stk. 4", "B20190000705", "7", 0⟩]
def expectedExtFaults_B20190000705_0 : List ParaFault := []
theorem ext_verified_B20190000705_0 : checkExtParaRefsTo DkLaw.D.B20190000705.law extRefs_B20190000705_0 = expectedExtFaults_B20190000705_0 := by decide +kernel

end DkLaw.C.B20200067705
