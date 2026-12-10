import DkLaw.Basic
import DkLaw.D.A20190092829
import DkLaw.D.A20200012129
import DkLaw.D.A20220034130
import DkLaw.D.A20230118129
import DkLaw.D.A20240046029
import DkLaw.D.A20250099529
import DkLaw.D.A20250150029

namespace DkLaw.C.B20260100505
open DkLaw

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20190092829", "52", 2⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 35", "A20200012129", "4", 0⟩, ⟨"§ 35", "A20200012129", "6", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20220034130", "72", 4⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 35", "A20230118129", "5", 0⟩, ⟨"§ 35", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20240046029", "3", 2⟩, ⟨"§ 13, stk. 1", "A20240046029", "3", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20250099529", "10", 5⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 39, stk. 1", "A20250150029", "7 m", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20260100505
