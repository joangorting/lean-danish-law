import DkLaw.Basic
import DkLaw.D.A20230063929
import DkLaw.D.B20240047005

namespace DkLaw.C.B20260070805
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 34", "A20230063929", "18", 1⟩, ⟨"§ 34", "A20230063929", "19", 1⟩, ⟨"§ 34", "A20230063929", "19", 2⟩, ⟨"§ 34", "A20230063929", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

def extRefs_B20240047005_0 : List ExtParaRef := [⟨"§ 14", "B20240047005", "3", 3⟩, ⟨"§ 17, stk. 1", "B20240047005", "3", 3⟩, ⟨"§ 20, stk. 1", "B20240047005", "3", 3⟩, ⟨"§ 20, stk. 2", "B20240047005", "3", 3⟩]
def expectedExtFaults_B20240047005_0 : List ParaFault := []
theorem ext_verified_B20240047005_0 : checkExtParaRefsTo DkLaw.D.B20240047005.law extRefs_B20240047005_0 = expectedExtFaults_B20240047005_0 := by decide +kernel

end DkLaw.C.B20260070805
