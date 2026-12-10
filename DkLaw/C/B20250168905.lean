import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250168905
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 12", "A20250150029", "7", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260079329", "16", 0⟩, ⟨"§ 3, stk. 2", "A20260079329", "20", 0⟩, ⟨"§ 3, stk. 3", "A20260079329", "16", 0⟩, ⟨"§ 3, stk. 3", "A20260079329", "20", 0⟩, ⟨"§ 5, stk. 1", "A20260079329", "16", 0⟩, ⟨"§ 5, stk. 1", "A20260079329", "20", 0⟩, ⟨"§ 6", "A20260079329", "83", 0⟩, ⟨"§ 10, stk. 1", "A20260079329", "81", 0⟩, ⟨"§ 10, stk. 1", "A20260079329", "85", 2⟩, ⟨"§ 11", "A20260079329", "16", 0⟩, ⟨"§ 11", "A20260079329", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "29", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260089629", "91", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "78", 0⟩, ⟨"§ 11", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250168905
