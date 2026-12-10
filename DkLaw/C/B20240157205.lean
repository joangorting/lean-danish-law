import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.B20210205805
import DkLaw.D.B20240111005

namespace DkLaw.C.B20240157205
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250103829", "93", 3⟩, ⟨"Indledning (hjemmel)", "A20250103829", "93", 3⟩, ⟨"Indledning (hjemmel)", "A20250103829", "93", 4⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_B20210205805_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20210205805", "22", 2⟩, ⟨"§ 1, stk. 2", "B20210205805", "49", 2⟩]
def expectedExtFaults_B20210205805_0 : List ParaFault := []
theorem ext_verified_B20210205805_0 : checkExtParaRefsTo DkLaw.D.B20210205805.law extRefs_B20210205805_0 = expectedExtFaults_B20210205805_0 := by decide +kernel

def extRefs_B20240111005_0 : List ExtParaRef := [⟨"§ 3", "B20240111005", "11", 1⟩, ⟨"§ 5, stk. 2", "B20240111005", "11", 1⟩, ⟨"§ 5, stk. 2", "B20240111005", "11", 2⟩]
def expectedExtFaults_B20240111005_0 : List ParaFault := []
theorem ext_verified_B20240111005_0 : checkExtParaRefsTo DkLaw.D.B20240111005.law extRefs_B20240111005_0 = expectedExtFaults_B20240111005_0 := by decide +kernel

end DkLaw.C.B20240157205
