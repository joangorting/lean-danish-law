import DkLaw.Basic
import DkLaw.D.A20210173629
import DkLaw.D.A20250174129
import DkLaw.D.A20260002329
import DkLaw.D.A20260044229

namespace DkLaw.C.B20150122905
open DkLaw

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 23", "A20210173629", "1", 6⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := []
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 23", "A20250174129", "33", 1⟩, ⟨"§ 23", "A20250174129", "33", 2⟩, ⟨"§ 23", "A20250174129", "33", 3⟩, ⟨"§ 23", "A20250174129", "33", 4⟩, ⟨"§ 23", "A20250174129", "33", 6⟩, ⟨"§ 23", "A20250174129", "36", 2⟩, ⟨"§ 23", "A20250174129", "70", 4⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260002329_0 : List ExtParaRef := [⟨"§ 23", "A20260002329", "3", 0⟩, ⟨"§ 23", "A20260002329", "3 a", 4⟩, ⟨"§ 23", "A20260002329", "7", 2⟩]
def expectedExtFaults_A20260002329_0 : List ParaFault := []
theorem ext_verified_A20260002329_0 : checkExtParaRefsTo DkLaw.D.A20260002329.law extRefs_A20260002329_0 = expectedExtFaults_A20260002329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 23", "A20260044229", "74", 1⟩, ⟨"§ 23", "A20260044229", "78 a", 3⟩, ⟨"§ 23", "A20260044229", "80", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20150122905
