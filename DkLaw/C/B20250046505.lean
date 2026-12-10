import DkLaw.Basic
import DkLaw.D.A20250118229
import DkLaw.D.A20260043329
import DkLaw.D.B20050050205
import DkLaw.D.B20250068205

namespace DkLaw.C.B20250046505
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"§ 1", "A20250118229", "6", 0⟩, ⟨"§ 1", "A20250118229", "10", 0⟩, ⟨"§ 1", "A20250118229", "13", 0⟩, ⟨"§ 1", "A20250118229", "19", 0⟩, ⟨"§ 1", "A20250118229", "11", 0⟩, ⟨"§ 1", "A20250118229", "42", 4⟩, ⟨"§ 1", "A20250118229", "42", 5⟩, ⟨"§ 1", "A20250118229", "18 a", 0⟩, ⟨"§ 1", "A20250118229", "10 a", 0⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 2", "A20260043329", "26", 0⟩, ⟨"§ 2", "A20260043329", "36", 2⟩, ⟨"§ 2", "A20260043329", "36", 3⟩, ⟨"§ 2", "A20260043329", "36", 4⟩, ⟨"§ 2", "A20260043329", "37", 0⟩, ⟨"§ 2", "A20260043329", "38", 1⟩, ⟨"§ 2", "A20260043329", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20260043329", "1", 8⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_B20050050205_0 : List ExtParaRef := [⟨"§ 1", "B20050050205", "9", 0⟩, ⟨"§ 1", "B20050050205", "15", 0⟩]
def expectedExtFaults_B20050050205_0 : List ParaFault := []
theorem ext_verified_B20050050205_0 : checkExtParaRefsTo DkLaw.D.B20050050205.law extRefs_B20050050205_0 = expectedExtFaults_B20050050205_0 := by decide +kernel

def extRefs_B20250068205_0 : List ExtParaRef := [⟨"§ 1", "B20250068205", "20", 0⟩]
def expectedExtFaults_B20250068205_0 : List ParaFault := []
theorem ext_verified_B20250068205_0 : checkExtParaRefsTo DkLaw.D.B20250068205.law extRefs_B20250068205_0 = expectedExtFaults_B20250068205_0 := by decide +kernel

end DkLaw.C.B20250046505
