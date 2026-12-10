import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250127405
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20170012629", "26", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20240114929", "14", 0⟩, ⟨"§ 7, stk. 3", "A20240114929", "14 a", 0⟩, ⟨"§ 10, stk. 3", "A20240114929", "2", 2⟩, ⟨"§ 14, stk. 1", "A20240114929", "22", 0⟩, ⟨"§ 17", "A20240114929", "22", 2⟩, ⟨"§ 18, stk. 2", "A20240114929", "23", 0⟩, ⟨"§ 18, stk. 2", "A20240114929", "28", 0⟩, ⟨"§ 18, stk. 2", "A20240114929", "30", 0⟩, ⟨"§ 18, stk. 2", "A20240114929", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "25", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20240123029", "5 a", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260084229", "22", 0⟩, ⟨"§ 14, stk. 1", "A20260084229", "24 a", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250127405
