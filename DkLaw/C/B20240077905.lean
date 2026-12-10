import DkLaw.Basic
import DkLaw.D.A20240039629
import DkLaw.D.A20260087029
import DkLaw.D.B20240070705

namespace DkLaw.C.B20240077905
open DkLaw

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "27", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260087029", "5", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_B20240070705_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "B20240070705", "13", 2⟩, ⟨"§ 6, stk. 2", "B20240070705", "13", 3⟩]
def expectedExtFaults_B20240070705_0 : List ParaFault := []
theorem ext_verified_B20240070705_0 : checkExtParaRefsTo DkLaw.D.B20240070705.law extRefs_B20240070705_0 = expectedExtFaults_B20240070705_0 := by decide +kernel

end DkLaw.C.B20240077905
