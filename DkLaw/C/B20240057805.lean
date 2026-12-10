import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20230128429
import DkLaw.D.A20250036229
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929

namespace DkLaw.C.B20240057805
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135329", "7", 10⟩, ⟨"Indledning (hjemmel)", "A20200135329", "7 b", 5⟩, ⟨"Indledning (hjemmel)", "A20200135329", "9 b", 6⟩, ⟨"Indledning (hjemmel)", "A20200135329", "9 c", 11⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230128429", "11", 12⟩, ⟨"Indledning (hjemmel)", "A20230128429", "11 b", 10⟩, ⟨"Indledning (hjemmel)", "A20230128429", "11 f", 5⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20250036229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250036229", "33", 11⟩]
def expectedExtFaults_A20250036229_0 : List ParaFault := []
theorem ext_verified_A20250036229_0 : checkExtParaRefsTo DkLaw.D.A20250036229.law extRefs_A20250036229_0 = expectedExtFaults_A20250036229_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250060429", "9", 16⟩, ⟨"Indledning (hjemmel)", "A20250060429", "9 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250060429", "11", 19⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250064929", "1", 7⟩, ⟨"Indledning (hjemmel)", "A20250064929", "8", 13⟩, ⟨"Indledning (hjemmel)", "A20250064929", "8 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250064929", "10", 17⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

end DkLaw.C.B20240057805
