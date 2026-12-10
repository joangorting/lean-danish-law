import DkLaw.Basic
import DkLaw.D.A20230000429
import DkLaw.D.A20240103129
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229
import DkLaw.D.B20230140805

namespace DkLaw.C.B20240080905
open DkLaw

def extRefs_A20230000429_0 : List ExtParaRef := [⟨"§ 1", "A20230000429", "21", 0⟩, ⟨"§ 1", "A20230000429", "25", 0⟩]
def expectedExtFaults_A20230000429_0 : List ParaFault := []
theorem ext_verified_A20230000429_0 : checkExtParaRefsTo DkLaw.D.A20230000429.law extRefs_A20230000429_0 = expectedExtFaults_A20230000429_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "3", 8⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "20", 0⟩, ⟨"§ 1", "A20240114929", "21", 0⟩, ⟨"§ 1", "A20240114929", "25", 0⟩, ⟨"§ 1", "A20240114929", "26", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "19", 0⟩, ⟨"§ 1", "A20260084229", "28", 0⟩, ⟨"§ 1", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20230140805_0 : List ExtParaRef := [⟨"§ 1", "B20230140805", "49", 0⟩, ⟨"§ 1", "B20230140805", "50", 0⟩, ⟨"§ 1", "B20230140805", "53", 0⟩, ⟨"§ 1", "B20230140805", "57", 0⟩]
def expectedExtFaults_B20230140805_0 : List ParaFault := []
theorem ext_verified_B20230140805_0 : checkExtParaRefsTo DkLaw.D.B20230140805.law extRefs_B20230140805_0 = expectedExtFaults_B20230140805_0 := by decide +kernel

end DkLaw.C.B20240080905
