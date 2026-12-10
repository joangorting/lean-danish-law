import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.B20230080905
import DkLaw.D.B20230085505

namespace DkLaw.C.B20210242405
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230109129", "4", 0⟩, ⟨"§ 1, stk. 1", "A20230109129", "8", 0⟩, ⟨"§ 1, stk. 1", "A20230109129", "17", 0⟩, ⟨"§ 1, stk. 1", "A20230109129", "18", 0⟩, ⟨"§ 1, stk. 1", "A20230109129", "21", 0⟩, ⟨"§ 1, stk. 2", "A20230109129", "103", 3⟩, ⟨"§ 1, stk. 2", "A20230109129", "103", 4⟩, ⟨"§ 1, stk. 3", "A20230109129", "104", 0⟩, ⟨"§ 21, stk. 1", "A20230109129", "111", 8⟩, ⟨"§ 26", "A20230109129", "111", 0⟩, ⟨"§ 26", "A20230109129", "107", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "103", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "111", 8⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "114", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_B20230080905_0 : List ExtParaRef := [⟨"§ 5", "B20230080905", "3", 0⟩, ⟨"§ 5", "B20230080905", "25", 0⟩, ⟨"§ 7", "B20230080905", "19", 1⟩, ⟨"§ 7", "B20230080905", "20", 1⟩, ⟨"§ 7", "B20230080905", "21", 0⟩, ⟨"§ 7", "B20230080905", "23", 0⟩]
def expectedExtFaults_B20230080905_0 : List ParaFault := []
theorem ext_verified_B20230080905_0 : checkExtParaRefsTo DkLaw.D.B20230080905.law extRefs_B20230080905_0 = expectedExtFaults_B20230080905_0 := by decide +kernel

def extRefs_B20230085505_0 : List ExtParaRef := [⟨"§ 4", "B20230085505", "2", 1⟩]
def expectedExtFaults_B20230085505_0 : List ParaFault := []
theorem ext_verified_B20230085505_0 : checkExtParaRefsTo DkLaw.D.B20230085505.law extRefs_B20230085505_0 = expectedExtFaults_B20230085505_0 := by decide +kernel

end DkLaw.C.B20210242405
