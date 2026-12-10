import DkLaw.Basic
import DkLaw.D.A20230067830
import DkLaw.D.A20230151029

namespace DkLaw.C.B20240007905
open DkLaw

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230067830", "5", 0⟩, ⟨"§ 4, stk. 2", "A20230067830", "5", 1⟩, ⟨"§ 5, stk. 1", "A20230067830", "6", 0⟩, ⟨"§ 6, stk. 1", "A20230067830", "7", 0⟩, ⟨"§ 6, stk. 2", "A20230067830", "7", 1⟩, ⟨"§ 7, stk. 1", "A20230067830", "8", 0⟩, ⟨"§ 9, stk. 1", "A20230067830", "11", 0⟩, ⟨"§ 9, stk. 2", "A20230067830", "5", 1⟩, ⟨"§ 10, stk. 1", "A20230067830", "11", 3⟩, ⟨"§ 11, stk. 1", "A20230067830", "12", 0⟩, ⟨"§ 14, stk. 2", "A20230067830", "5", 0⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := []
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 1", "A20230151029", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20230151029", "56", 2⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

end DkLaw.C.B20240007905
