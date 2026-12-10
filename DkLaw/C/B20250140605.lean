import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20250128629
import DkLaw.D.B20230057705

namespace DkLaw.C.B20250140605
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250033129", "135", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250128629", "9", 1⟩, ⟨"§ 4, stk. 1", "A20250128629", "30 a", 2⟩, ⟨"§ 4, stk. 1", "A20250128629", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "37 a", 7⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_B20230057705_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20230057705", "2", 0⟩, ⟨"§ 4, stk. 1", "B20230057705", "12", 0⟩, ⟨"§ 4, stk. 1", "B20230057705", "13", 2⟩, ⟨"§ 4, stk. 2", "B20230057705", "20", 1⟩, ⟨"§ 4, stk. 2", "B20230057705", "20", 2⟩, ⟨"§ 4, stk. 2", "B20230057705", "20", 3⟩, ⟨"§ 7, stk. 5", "B20230057705", "3", 0⟩]
def expectedExtFaults_B20230057705_0 : List ParaFault := []
theorem ext_verified_B20230057705_0 : checkExtParaRefsTo DkLaw.D.B20230057705.law extRefs_B20230057705_0 = expectedExtFaults_B20230057705_0 := by decide +kernel

end DkLaw.C.B20250140605
