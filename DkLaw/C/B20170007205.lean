import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20230112905

namespace DkLaw.C.B20170007205
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "74", 1⟩, ⟨"§ 2, stk. 1", "A20260098229", "74", 1⟩, ⟨"§ 4, stk. 1", "A20260098229", "74", 0⟩, ⟨"§ 6, stk. 1", "A20260098229", "110 b", 5⟩, ⟨"§ 8, stk. 1", "A20260098229", "110 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "110 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20230112905_0 : List ExtParaRef := [⟨"§ 3", "B20230112905", "5", 0⟩, ⟨"§ 3", "B20230112905", "9", 0⟩, ⟨"§ 7", "B20230112905", "5", 0⟩, ⟨"§ 7", "B20230112905", "9", 0⟩]
def expectedExtFaults_B20230112905_0 : List ParaFault := []
theorem ext_verified_B20230112905_0 : checkExtParaRefsTo DkLaw.D.B20230112905.law extRefs_B20230112905_0 = expectedExtFaults_B20230112905_0 := by decide +kernel

end DkLaw.C.B20170007205
